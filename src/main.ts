import { RestServer } from '@libs/boat';
import { AppModule } from './app';

void RestServer.make(AppModule, { addValidationContainer: true });