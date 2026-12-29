export interface SbDomains {
  domainId: string;
  slug: string;
  name: string;
  description?: string | null;
  isActive: boolean;
  createdAt?: Date | string | null;
  createdBy?: string | null;
  updatedAt?: Date | string | null;
  updatedBy?: string | null;
}
