export interface SbKnowledgeResources {
  resourceId: string;
  title?: string | null;
  content: string;
  domainId: string;
  createdBy?: string | null;
  createdAt?: Date | string | null;
  updatedAt?: Date | string | null;
  updatedBy?: string | null;
  chunkCount?: number;
}
