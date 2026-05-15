import React, { useState } from 'react';
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card';
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs';
import { Badge } from '@/components/ui/badge';
import { Button } from '@/components/ui/button';
import { ArrowRight, Play, Zap, Server, MessageSquare } from 'lucide-react';

interface ArchitecturePattern {
  id: string;
  name: string;
  description: string;
  icon: React.ReactNode;
  pros: string[];
  cons: string[];
  useCases: string[];
  complexity: 'Low' | 'Medium' | 'High';
  scalability: 'Low' | 'Medium' | 'High';
  cost: 'Low' | 'Medium' | 'High';
}

const patterns: ArchitecturePattern[] = [
  {
    id: 'monolith',
    name: 'Monolithic',
    description: 'Single application handling all video processing steps',
    icon: <Server className="h-6 w-6" />,
    pros: [
      'Simple to develop and deploy',
      'Easy debugging and testing',
      'Low operational overhead',
      'Strong consistency guarantees'
    ],
    cons: [
      'Limited scalability',
      'Single point of failure',
      'Difficult to update individual components',
      'Resource contention between processes'
    ],
    useCases: [
      'Small-scale video processing',
      'Prototyping and MVP',
      'Internal tools with predictable load'
    ],
    complexity: 'Low',
    scalability: 'Low',
    cost: 'Low'
  },
  {
    id: 'microservices',
    name: 'Microservices',
    description: 'Independent services for each video processing step',
    icon: <Play className="h-6 w-6" />,
    pros: [
      'High scalability and fault isolation',
      'Independent deployment and updates',
      'Technology diversity per service',
      'Better team organization'
    ],
    cons: [
      'Complex distributed system',
      'Network latency and reliability issues',
      'Data consistency challenges',
      'Higher operational complexity'
    ],
    useCases: [
      'Large-scale video platforms',
      'Multi-tenant systems',
      'Complex processing workflows'
    ],
    complexity: 'High',
    scalability: 'High',
    cost: 'High'
  },
  {
    id: 'event-driven',
    name: 'Event-Driven',
    description: 'Processing steps triggered by events/messages',
    icon: <MessageSquare className="h-6 w-6" />,
    pros: [
      'Loose coupling between components',
      'High scalability and resilience',
      'Real-time processing capabilities',
      'Better resource utilization'
    ],
    cons: [
      'Event ordering and consistency challenges',
      'Debugging distributed workflows',
      'Message broker dependency',
      'Complex error handling'
    ],
    useCases: [
      'Real-time video processing',
      'Asynchronous workflows',
      'Systems requiring high availability'
    ],
    complexity: 'Medium',
    scalability: 'High',
    cost: 'Medium'
  },
  {
    id: 'serverless',
    name: 'Serverless',
    description: 'Function-as-a-Service for processing steps',
    icon: <Zap className="h-6 w-6" />,
    pros: [
      'Auto-scaling and pay-per-use',
      'No infrastructure management',
      'High availability and fault tolerance',
      'Rapid development and deployment'
    ],
    cons: [
      'Cold start latency',
      'Vendor lock-in concerns',
      'Limited execution time constraints',
      'Complex state management'
    ],
    useCases: [
      'Variable/spiky workloads',
      'Cost-optimized processing',
      'Prototyping and experimentation'
    ],
    complexity: 'Medium',
    scalability: 'High',
    cost: 'Low'
  }
];

const ArchitectureVisualization = ({ pattern }: { pattern: ArchitecturePattern }) => {
  const getComplexityColor = (level: string) => {
    switch (level) {
      case 'Low': return 'bg-green-100 text-green-800';
      case 'Medium': return 'bg-yellow-100 text-yellow-800';
      case 'High': return 'bg-red-100 text-red-800';
      default: return 'bg-gray-100 text-gray-800';
    }
  };

  return (
    <div className="space-y-6">
      <div className="grid grid-cols-1 md:grid-cols-3 gap-4">
        <div className="bg-gradient-to-br from-blue-50 to-indigo-100 rounded-lg p-4">
          <h3 className="font-semibold text-sm text-blue-900 mb-2">Complexity</h3>
          <Badge className={getComplexityColor(pattern.complexity)}>
            {pattern.complexity}
          </Badge>
        </div>
        <div className="bg-gradient-to-br from-green-50 to-emerald-100 rounded-lg p-4">
          <h3 className="font-semibold text-sm text-green-900 mb-2">Scalability</h3>
          <Badge className={getComplexityColor(pattern.scalability)}>
            {pattern.scalability}
          </Badge>
        </div>
        <div className="bg-gradient-to-br from-purple-50 to-violet-100 rounded-lg p-4">
          <h3 className="font-semibold text-sm text-purple-900 mb-2">Cost</h3>
          <Badge className={getComplexityColor(pattern.cost)}>
            {pattern.cost}
          </Badge>
        </div>
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 gap-6">
        <Card>
          <CardHeader>
            <CardTitle className="text-green-600">Pros</CardTitle>
          </CardHeader>
          <CardContent>
            <ul className="space-y-2">
              {pattern.pros.map((pro, index) => (
                <li key={index} className="flex items-start">
                  <span className="text-green-500 mr-2">✓</span>
                  <span>{pro}</span>
                </li>
              ))}
            </ul>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle className="text-red-600">Cons</CardTitle>
          </CardHeader>
          <CardContent>
            <ul className="space-y-2">
              {pattern.cons.map((con, index) => (
                <li key={index} className="flex items-start">
                  <span className="text-red-500 mr-2">✗</span>
                  <span>{con}</span>
                </li>
              ))}
            </ul>
          </CardContent>
        </Card>
      </div>

      <Card>
        <CardHeader>
          <CardTitle>Ideal Use Cases</CardTitle>
        </CardHeader>
        <CardContent>
          <div className="flex flex-wrap gap-2">
            {pattern.useCases.map((useCase, index) => (
              <Badge key={index} variant="secondary" className="text-sm">
                {useCase}
              </Badge>
            ))}
          </div>
        </CardContent>
      </Card>
    </div>
  );
};

const ArchitectureDiagram = ({ pattern }: { pattern: ArchitecturePattern }) => {
  const getDiagram = (patternId: string) => {
    switch (patternId) {
      case 'monolith':
        return (
          <div className="bg-gradient-to-br from-gray-50 to-gray-100 rounded-lg p-6">
            <div className="text-center space-y-4">
              <div className="bg-blue-500 text-white rounded-lg p-4 mx-auto max-w-md">
                <h4 className="font-bold">Monolithic Application</h4>
                <div className="mt-2 space-y-1 text-sm">
                  <div className="bg-blue-400 rounded p-1">Upload</div>
                  <div className="bg-blue-400 rounded p-1">Transcode</div>
                  <div className="bg-blue-400 rounded p-1">Analyze</div>
                  <div className="bg-blue-400 rounded p-1">Store</div>
                </div>
              </div>
              <div className="text-sm text-gray-600">
                All components run within a single process
              </div>
            </div>
          </div>
        );
      case 'microservices':
        return (
          <div className="bg-gradient-to-br from-blue-50 to-indigo-100 rounded-lg p-6">
            <div className="grid grid-cols-2 md:grid-cols-4 gap-4 text-center">
              {['Upload', 'Transcode', 'Analyze', 'Store'].map((service, index) => (
                <div key={index} className="bg-white rounded-lg p-3 shadow-sm">
                  <div className="bg-green-500 text-white rounded-full w-8 h-8 mx-auto mb-2 flex items-center justify-center">
                    {index + 1}
                  </div>
                  <div className="text-sm font-medium">{service} Service</div>
                </div>
              ))}
            </div>
            <div className="text-center mt-4 text-sm text-gray-600">
              Independent services communicating via API calls
            </div>
          </div>
        );
      case 'event-driven':
        return (
          <div className="bg-gradient-to-br from-purple-50 to-violet-100 rounded-lg p-6">
            <div className="flex flex-col items-center space-y-4">
              <div className="bg-purple-500 text-white rounded-lg p-3 w-full max-w-md text-center">
                Message Broker
              </div>
              <div className="grid grid-cols-4 gap-2 w-full">
                {['Upload', 'Transcode', 'Analyze', 'Store'].map((service, index) => (
                  <div key={index} className="bg-white rounded p-2 text-center text-sm">
                    {service}
                  </div>
                ))}
              </div>
            </div>
            <div className="text-center mt-4 text-sm text-gray-600">
              Services react to events published to a message broker
            </div>
          </div>
        );
      case 'serverless':
        return (
          <div className="bg-gradient-to-br from-orange-50 to-amber-100 rounded-lg p-6">
            <div className="grid grid-cols-2 md:grid-cols-4 gap-3 text-center">
              {['Upload', 'Transcode', 'Analyze', 'Store'].map((func, index) => (
                <div key={index} className="bg-white rounded-lg p-2 shadow-sm">
                  <div className="bg-orange-500 text-white rounded w-6 h-6 mx-auto mb-1 text-xs flex items-center justify-center">
                    λ
                  </div>
                  <div className="text-xs font-medium">{func} Function</div>
                </div>
              ))}
            </div>
            <div className="text-center mt-4 text-sm text-gray-600">
              Stateless functions triggered by events, auto-scaling
            </div>
          </div>
        );
      default:
        return null;
    }
  };

  return getDiagram(pattern.id);
};

function App() {
  const [selectedPattern, setSelectedPattern] = useState(patterns[0]);

  return (
    <div className="min-h-screen bg-gradient-to-br from-slate-50 to-blue-50">
      <div className="container mx-auto px-4 py-8">
        <div className="text-center mb-8">
          <h1 className="text-4xl font-bold text-gray-900 mb-4">
            Video Processing Pipeline Architecture Patterns
          </h1>
          <p className="text-lg text-gray-600 max-w-3xl mx-auto">
            Compare four different approaches to building scalable video processing systems
          </p>
        </div>

        <Tabs defaultValue="monolith" className="space-y-6">
          <TabsList className="grid grid-cols-2 md:grid-cols-4 w-full">
            {patterns.map((pattern) => (
              <TabsTrigger
                key={pattern.id}
                value={pattern.id}
                onClick={() => setSelectedPattern(pattern)}
                className="flex items-center gap-2"
              >
                {pattern.icon}
                {pattern.name}
              </TabsTrigger>
            ))}
          </TabsList>

          {patterns.map((pattern) => (
            <TabsContent key={pattern.id} value={pattern.id} className="space-y-6">
              <div className="grid grid-cols-1 lg:grid-cols-2 gap-8">
                <Card>
                  <CardHeader>
                    <CardTitle className="flex items-center gap-2">
                      {pattern.icon}
                      {pattern.name} Architecture
                    </CardTitle>
                    <CardDescription>
                      {pattern.description}
                    </CardDescription>
                  </CardHeader>
                  <CardContent>
                    <ArchitectureDiagram pattern={pattern} />
                  </CardContent>
                </Card>

                <Card>
                  <CardHeader>
                    <CardTitle>Characteristics & Trade-offs</CardTitle>
                  </CardHeader>
                  <CardContent>
                    <ArchitectureVisualization pattern={pattern} />
                  </CardContent>
                </Card>
              </div>

              <Card>
                <CardHeader>
                  <CardTitle>When to Choose {pattern.name}</CardTitle>
                </CardHeader>
                <CardContent>
                  <div className="prose max-w-none">
                    <p className="text-gray-700">
                      The {pattern.name.toLowerCase()} architecture is particularly suitable when you need:
                    </p>
                    <ul className="mt-2 space-y-1">
                      {pattern.useCases.map((useCase, index) => (
                        <li key={index} className="flex items-center">
                          <ArrowRight className="h-4 w-4 mr-2 text-blue-500" />
                          {useCase}
                        </li>
                      ))}
                    </ul>
                  </div>
                </CardContent>
              </Card>
            </TabsContent>
          ))}
        </Tabs>

        <div className="mt-12 bg-white rounded-lg shadow-sm border p-6">
          <h2 className="text-2xl font-bold mb-4">Architecture Comparison Matrix</h2>
          <div className="overflow-x-auto">
            <table className="w-full text-sm">
              <thead>
                <tr className="border-b">
                  <th className="text-left p-3">Pattern</th>
                  <th className="text-left p-3">Complexity</th>
                  <th className="text-left p-3">Scalability</th>
                  <th className="text-left p-3">Cost</th>
                  <th className="text-left p-3">Best For</th>
                </tr>
              </thead>
              <tbody>
                {patterns.map((pattern) => (
                  <tr key={pattern.id} className="border-b hover:bg-gray-50">
                    <td className="p-3 font-medium">{pattern.name}</td>
                    <td className="p-3">
                      <Badge className={pattern.complexity === 'High' ? 'bg-red-100 text-red-800' :
                                       pattern.complexity === 'Medium' ? 'bg-yellow-100 text-yellow-800' :
                                       'bg-green-100 text-green-800'}>
                        {pattern.complexity}
                      </Badge>
                    </td>
                    <td className="p-3">
                      <Badge className={pattern.scalability === 'High' ? 'bg-green-100 text-green-800' :
                                       pattern.scalability === 'Medium' ? 'bg-yellow-100 text-yellow-800' :
                                       'bg-red-100 text-red-800'}>
                        {pattern.scalability}
                      </Badge>
                    </td>
                    <td className="p-3">
                      <Badge className={pattern.cost === 'High' ? 'bg-red-100 text-red-800' :
                                       pattern.cost === 'Medium' ? 'bg-yellow-100 text-yellow-800' :
                                       'bg-green-100 text-green-800'}>
                        {pattern.cost}
                      </Badge>
                    </td>
                    <td className="p-3 text-gray-600">{pattern.useCases[0]}</td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        </div>
      </div>
    </div>
  );
}

export default App;